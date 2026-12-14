// ##### extgen :: Auto-generated file do not edit!! #####

// #####################################################################
// # Macros
// #####################################################################

// #####################################################################
// # Enums
// #####################################################################

enum LiffResult
{
    Ok = 0,
    NotInitialized = -1,
    AlreadyInitialized = -2,
    InvalidArgument = -3,
    Unsupported = -4,
    Busy = -5,
    NotLoggedIn = -6,
    InternalError = -7
}

// #####################################################################
// # Constructors
// #####################################################################

// #####################################################################
// # Codecs
// #####################################################################

// #####################################################################
// # Functions
// #####################################################################

/**
 * @param {String} _liff_id
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_init(_liff_id, _callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _liff_id, type: String
    if (!is_string(_liff_id)) show_error($"{_GMFUNCTION_} :: _liff_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_liff_id));
    buffer_write(__args_buffer__, buffer_string, _liff_id);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_init(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function liff_is_initialized (no wrapper is required)


// Skipping function liff_is_available (no wrapper is required)


// Skipping function liff_is_mock (no wrapper is required)


// Skipping function liff_last_error (no wrapper is required)


// Skipping function liff_get_extension_version (no wrapper is required)


// Skipping function liff_get_sdk_version (no wrapper is required)


// Skipping function liff_get_os (no wrapper is required)


// Skipping function liff_get_app_language (no wrapper is required)


// Skipping function liff_get_line_version (no wrapper is required)


// Skipping function liff_is_in_client (no wrapper is required)


// Skipping function liff_is_logged_in (no wrapper is required)


// Skipping function liff_is_api_available (no wrapper is required)


// Skipping function liff_get_context_json (no wrapper is required)


// Skipping function liff_get_context_type (no wrapper is required)


// Skipping function liff_get_view_type (no wrapper is required)


// Skipping function liff_login (no wrapper is required)


// Skipping function liff_logout (no wrapper is required)


// Skipping function liff_get_access_token (no wrapper is required)


// Skipping function liff_get_id_token (no wrapper is required)


// Skipping function liff_get_decoded_id_token_json (no wrapper is required)


/**
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_get_profile(_callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_get_profile(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_get_friendship(_callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_get_friendship(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {String} _template_id
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_request_friendship(_template_id, _callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _template_id, type: String
    if (!is_string(_template_id)) show_error($"{_GMFUNCTION_} :: _template_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_template_id));
    buffer_write(__args_buffer__, buffer_string, _template_id);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_request_friendship(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {String} _permission
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_permission_query(_permission, _callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _permission, type: String
    if (!is_string(_permission)) show_error($"{_GMFUNCTION_} :: _permission expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_permission));
    buffer_write(__args_buffer__, buffer_string, _permission);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_permission_query(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_permission_get_granted_all(_callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_permission_get_granted_all(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_permission_request_all(_callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_permission_request_all(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {String} _messages_json
 * @param {Bool} _is_multiple
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_share_target_picker(_messages_json, _is_multiple, _callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _messages_json, type: String
    if (!is_string(_messages_json)) show_error($"{_GMFUNCTION_} :: _messages_json expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_messages_json));
    buffer_write(__args_buffer__, buffer_string, _messages_json);

    // param: _is_multiple, type: Bool
    if (!is_bool(_is_multiple)) show_error($"{_GMFUNCTION_} :: _is_multiple expected bool", true);
    buffer_write(__args_buffer__, buffer_bool, _is_multiple);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_share_target_picker(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {String} _messages_json
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_send_messages(_messages_json, _callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _messages_json, type: String
    if (!is_string(_messages_json)) show_error($"{_GMFUNCTION_} :: _messages_json expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_messages_json));
    buffer_write(__args_buffer__, buffer_string, _messages_json);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_send_messages(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_scan_code(_callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_scan_code(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function liff_open_window (no wrapper is required)


// Skipping function liff_close_window (no wrapper is required)


/**
 * @param {String} _url
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_permanent_link_create(_url, _callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _url, type: String
    if (!is_string(_url)) show_error($"{_GMFUNCTION_} :: _url expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_url));
    buffer_write(__args_buffer__, buffer_string, _url);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_permanent_link_create(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {String} _url
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_create_shortcut_on_home_screen(_url, _callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _url, type: String
    if (!is_string(_url)) show_error($"{_GMFUNCTION_} :: _url expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_url));
    buffer_write(__args_buffer__, buffer_string, _url);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_create_shortcut_on_home_screen(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {String} _language
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_set_language(_language, _callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _language, type: String
    if (!is_string(_language)) show_error($"{_GMFUNCTION_} :: _language expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_language));
    buffer_write(__args_buffer__, buffer_string, _language);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_set_language(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_iap_request_consent_agreement(_callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_iap_request_consent_agreement(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {String} _product_ids_json
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_iap_get_platform_products(_product_ids_json, _callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _product_ids_json, type: String
    if (!is_string(_product_ids_json)) show_error($"{_GMFUNCTION_} :: _product_ids_json expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_product_ids_json));
    buffer_write(__args_buffer__, buffer_string, _product_ids_json);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_iap_get_platform_products(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

/**
 * @param {String} _product_id
 * @param {String} _order_id
 * @param {Function} _callback
 * @returns {Real}
 */
function liff_iap_create_payment(_product_id, _order_id, _callback)
{
    var __available__ = __GMLineMiniApps_is_available();
    if (!__available__) return;

    var __dispatcher__ = __GMLineMiniApps_get_dispatcher();

    var __args_buffer__ = __ext_core_get_args_buffer();

    // param: _product_id, type: String
    if (!is_string(_product_id)) show_error($"{_GMFUNCTION_} :: _product_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_product_id));
    buffer_write(__args_buffer__, buffer_string, _product_id);

    // param: _order_id, type: String
    if (!is_string(_order_id)) show_error($"{_GMFUNCTION_} :: _order_id expected string", true);
    buffer_write(__args_buffer__, buffer_u32, string_byte_length(_order_id));
    buffer_write(__args_buffer__, buffer_string, _order_id);

    // param: _callback, type: Function
    if (!is_callable(_callback)) show_error($"{_GMFUNCTION_} :: _callback expected callable type", true);
    var _callback_handle = __ext_core_function_register(_callback, __dispatcher__);
    buffer_write(__args_buffer__, buffer_u64, _callback_handle);

    var __return_value__ = __liff_iap_create_payment(buffer_get_address(__args_buffer__), buffer_tell(__args_buffer__));

    return __return_value__;
}

// Skipping function liff_mock_set (no wrapper is required)


// Skipping function liff_mock_clear (no wrapper is required)


/// @ignore
function __GMLineMiniApps_get_decoders()
{
    static __decoders__ = [];
    return __decoders__;
}
/// @ignore
function __GMLineMiniApps_get_dispatcher()
{
    static __dispatcher__ = new __GMNativeFunctionDispatcher(__GMLineMiniApps_invocation_handler, __GMLineMiniApps_get_decoders());
    return __dispatcher__;
}
/// @ignore
function __GMLineMiniApps_is_available()
{
    static __available__ = extension_exists("GMLineMiniApps");
    return __available__;
}
// #####################################################################
// # Exports
// #####################################################################

#export LiffResult, liff_init, liff_get_profile, liff_get_friendship, liff_request_friendship, liff_permission_query, liff_permission_get_granted_all, liff_permission_request_all, liff_share_target_picker, liff_send_messages, liff_scan_code, liff_permanent_link_create, liff_create_shortcut_on_home_screen, liff_set_language, liff_iap_request_consent_agreement, liff_iap_get_platform_products, liff_iap_create_payment
