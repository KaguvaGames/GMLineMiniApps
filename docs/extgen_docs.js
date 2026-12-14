/**
 * @function_partial liff_init
 * @param {String} liff_id
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_is_initialized
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial liff_is_available
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial liff_is_mock
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial liff_last_error
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_get_extension_version
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_get_sdk_version
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_get_os
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_get_app_language
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_get_line_version
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_is_in_client
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial liff_is_logged_in
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial liff_is_api_available
 * @param {String} api_name
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial liff_get_context_json
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_get_context_type
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_get_view_type
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_login
 * @param {String} redirect_uri
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_logout
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_get_access_token
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_get_id_token
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_get_decoded_id_token_json
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial liff_get_profile
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_get_friendship
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_request_friendship
 * @param {String} template_id
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_permission_query
 * @param {String} permission
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_permission_get_granted_all
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_permission_request_all
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_share_target_picker
 * @param {String} messages_json
 * @param {Bool} is_multiple
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_send_messages
 * @param {String} messages_json
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_scan_code
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_open_window
 * @param {String} url
 * @param {Bool} external
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_close_window
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_permanent_link_create
 * @param {String} url
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_create_shortcut_on_home_screen
 * @param {String} url
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_set_language
 * @param {String} language
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_iap_request_consent_agreement
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_iap_get_platform_products
 * @param {String} product_ids_json
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_iap_create_payment
 * @param {String} product_id
 * @param {String} order_id
 * @param {Function} callback
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_mock_set
 * @param {String} data_json
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial liff_mock_clear
 * @returns {Real}
 * @function_end
 */

/**
 * @enum_partial LiffResult
 * @member Ok
 * @member NotInitialized
 * @member AlreadyInitialized
 * @member InvalidArgument
 * @member Unsupported
 * @member Busy
 * @member NotLoggedIn
 * @member InternalError
 * @enum_end
 */

