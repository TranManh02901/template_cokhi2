
function getTaskComments(on_top = true, first_load = false, async = true) {
    if (is_sending) return;
    // let next_page = $('.more-log').data('page');
    // if (isNaN(page) || page != next_page) {
    //     return;
    // }

    let data = {
        task_id: current_task,
        shown_logs: new_logs_added,
        type: 'comment',
        // page: page,
    }

    data = JSON.stringify(data);

    buildLoadingGetTaskLog(true);

    startSending()

    $.ajax({
        headers: {
            'X-CSRF-Token': csrfToken
        },
        async: async,
        url: GET_LOGS,
        type: 'post',
        data: {
            token: TOKEN,
            data: data,
        },
        dataType: 'json',
        success: function (res) {
            console.log(res);
            if (res.res == 'done') {
                let logs = res.data;
                let keys = Object.keys(logs).reverse();
                if (keys.length > 0) {
                    keys.forEach(key => {
                        updateShownLogs(logs[key].id);
                        logs[key] = combineUserAndLog(logs[key]);
                        buildTaskComment(logs[key], on_top);
                    })
                } else if (!first_load) {
                    Swal.fire({
                        title: 'Thông báo',
                        text: 'Đã tải hết bình luận!',
                        icon: 'warning',
                        keydownListenerCapture: true,
                    })
                }

            }
            buildLoadingGetTaskLog(false);
            endSending();
        },
        error: function (err) {
            console.log(err);
            Swal.fire({
                title: 'Thông báo',
                text: 'Có lỗi xảy ra',
                icon: 'error',
                keydownListenerCapture: true,
            })
            buildLoadingGetTaskLog(false);
            endSending();
        }
    });
}

$('.upload-image-button').click(function () {
    $('input:file')[0].click()
})

if (window.FileList && window.File && window.FileReader) {
    document.getElementById('file-selector').addEventListener('change', event => {
        $('.comment-image-list').empty();
        const fileList = event.target.files;

        for (var i = 0; i < fileList.length; i++) {
            if (i == 2) {
                Swal.fire({
                    icon: 'warning',
                    title: 'Giới hạn 2 số lượng ảnh đăng lên!',
                    confirmButtonColor: '#ed6522',
                    keydownListenerCapture: true,
                });
                return false;
            }

            const file = fileList[i];

            if (!file.type) {
                Swal.fire({
                    icon: 'warning',
                    title: 'File không được hỗ trợ!',
                    confirmButtonColor: '#ed6522',
                    keydownListenerCapture: true,
                });
                return;
            }
            if (!file.type.match('image.*')) {
                Swal.fire({
                    icon: 'warning',
                    title: 'File không phải là ảnh!',
                    confirmButtonColor: '#ed6522',
                    keydownListenerCapture: true,
                });
                return;
            }

            const fileSize = file.size / 1024 / 1024;
            if (fileSize > 5) {
                Swal.fire({
                    icon: 'warning',
                    title: 'Dung lượng file ảnh quá lớn.Hãy sử dụng ảnh từ 5MB trở xuống!',
                    confirmButtonColor: '#ed6522',
                    keydownListenerCapture: true,
                });
                return;
            }

            const reader = new FileReader();

            var output_html = '<img id="output-img-' + i + '" class="output-img-comment" >';
            $('.comment-image-list').append(output_html);

            var index = 0

            reader.addEventListener('load', event => {
                $(event).each(function (key, value) {

                    var output = document.getElementById('output-img-' + index);

                    output.src = "";
                    output.src = value.target.result;
                    index++;

                    if (index == 3) {
                        return false;
                    }
                });
            });
            reader.readAsDataURL(file);
        }
    });
}