[% server:run_if_function_exists_zonelyincludeoverrideforroute_basename %]
</div>
</div>
</div>
</div>
</div>
</div>
</div>
</div>
</div>
</div>
</div>

[% server:prepare_widgetsbytype_mvcfragmentvars_type_mvcfragmentvars_footerparents %]
<footer class="zn-footer veyra-footer" id="footer">
    <div id="quickanswers-container"></div>
    <div id="categories-container"></div>
    <div id="auctions-container"></div>
    <div id="consultation-container"></div>
    <div id="appeals-object-container"></div>
    <div id="support-notification-container"></div>

    <div class="container-xxl veyra-shell veyra-footer-panel">


    <div class="footer-main" id="feather-zonely2">
        <div class="veyra-footer-topline">
            <div class="veyra-footer-brand">
                <a href="/" class="footer-logo" aria-label="[% server:value_teamname_aria_label %]">
                    <img src="[% server:value_footerlogo_source %]"
                        width="210"
                        height="56"
                        alt="[% server:value_teamname_alt_text %]"
                        loading="lazy"
                        decoding="async">
                </a>
                <div>
                    <strong class="veyra-footer-name">[% server:value_teamname %]</strong>
                    [% server:if_footerdesc_not_equal %]
                        <p class="footer-copy">[% server:value_footerdesc %]</p>
                    [% server:end_footerdesc_not_equal %]
                </div>
            </div>
            [% server:if_not_empty_socialitems %]
                    <div class="footer-socials d-flex flex-wrap gap-2 my-2">

                        [% server:loop_socialitems_as_social %]
                            <a class="social-link"
                                href="[% server:value_social_url %]"
                                target="_blank"
                                rel="noopener"
                                aria-label="[% server:value_social_label_aria_label %]">
                                <i data-feather="[% server:value_social_icon_data_feather %]"></i>
                            </a>

                        [% server:end_socialitems_as_social %]
                    </div>

                [% server:end_not_empty_socialitems %]
        </div>
        <div class="veyra-footer-grid">

            <div class="veyra-footer-nav">
            [% server:loop_footerparents_as_index_parent %]
                <nav aria-label="[% server:value_parent_title %]">
                    <strong class="veyra-footer-group-title">[% server:value_parent_title %]</strong>
                [% server:if_not_empty_footerchildmap_parent_id %]

                    [% server:loop_parent_id_as_child %]

                        [% server:prepare_ismodal %]
                        <a class="footer-link"
                            href="[% server:value_child_link_url %]"
                            [% server:value_child_id_child_target %]>
                            [% server:value_child_icon %] <span>[% server:value_child_title %]</span>
                        </a>

                    [% server:end_parent_id_as_child %]

                [% server:else_not_empty_footerchildmap_parent_id %]

                    [% server:prepare_ismodal_primary %]
                    <a class="footer-link"
                        href="[% server:value_parent_link_url %]"
                        [% server:value_parent_id_parent_target %]>
                        [% server:value_parent_icon %] <span>[% server:value_parent_title_primary %]</span>
                    </a>

                [% server:end_not_empty_footerchildmap_parent_id %]
                </nav>
            [% server:end_footerparents_as_index_parent %]
            </div>
[% server:if_iswidgetactive_last_registers %]
    <section class="community-ribbon veyra-community">
        <div class="container-xxl community-ribbon-inner">
            <div class="community-ribbon-copy">
                <div class="community-ribbon-heading">
                    <strong>[% text:latest_records %]</strong>
                </div>
                <small>[% text:total %] [% server:value_totalusers %] [% text:user_registered_alert_lowercase %]</small>
            </div>

            <div class="community-users">

                [% server:loop_recentusers_as_user %]

                    [% server:prepare_uid_avatar_frame %]
                    <span class="community-user user-span"
                        data-user-id="[% server:value_uid_user_id %]"
                        aria-label="[% server:value_uid_title %]">
                        <span class="community-avatar avatar-stack">
                            <img src="[% server:value_avatar_source %]"
                                alt=""
                                loading="lazy"
                                decoding="async">

                            [% server:if_frame_not_equal %]
                                <img class="avatar-frame-overlay"
                                    src="[% server:value_frame_source %]"
                                    alt=""
                                    loading="lazy"
                                    decoding="async">

                            [% server:end_frame_not_equal %]
                        </span>
                        <span class="veyra-registration"><span class="veyra-registration-name">[% server:value_uid %]</span>[% server:result_recent_registration_date %]</span>

                    </span>

                [% server:end_recentusers_as_user %]
            </div>
        </div>
    </section>
[% server:end_iswidgetactive_last_registers %]



            <div class="footer-preferences" role="group" aria-label="[% server:text_regional_preferences_aria_label %]">
                <div class="veyra-footer-control">
                    <label for="currencySwitcher">[% text:currency %]</label>
                    <div class="footer-pill footer-currency-pill footer-preference-currency">
                        <select class="form-select form-select-sm" id="currencySwitcher">
                            [% server:prepare_mvcfragmentvars %]
                            <option value="[% server:value_currency_cpay_field_value %]" data-rate="[% value currency.rate %]" data-symbol="[% value currency.symbol %]"
                                [% server:value_cookie_active_currency_cpay %]>
                                [% server:value_currency_label %] </option>
                            [% server:end_prepare_widgetsbytype_mvcfragmentvars_type_mvcfragmentvars_footerparents %]
                        </select>
                    </div>
                </div>
                <div class="veyra-footer-control">
                    <span id="veyra-footer-language-label">[% text:language %]</span>
                    <div id="lang_selector_dropdown"
                        class="footer-pill footer-language-pill footer-preference-language"></div>
                </div>
            </div>
        </div>
    </div>


    <div class="footer-bottom">
        <div class="container-xxl veyra-shell footer-bottom-inner d-flex align-items-center justify-content-between flex-wrap gap-2">
            <div class="footer-bottom-start">
                <div class="footer-copyright-group">
                    <div>© [% server:result_date %] [% server:value_teamname %] </div>
                    [% server:if_getsettings_dmcastatus_equal %]
                    <div class="footer-dmca">
                        <a href="https://www.dmca.com/compliance/[% server:value_server_http_host_url %]"
                            target="_blank"
                            rel="noopener">
                            <img src="https://images.dmca.com/Badges/dmca-badge-w150-5x1-01.png?ID=bac47e83-29f9-4303-b910-c2a4ef1f0647"
                                alt="[% text:dmca_uppercase %]"
                                loading="lazy"
                                decoding="async">
                        </a>
                    </div>
                    [% server:end_getsettings_dmcastatus_equal %]
                </div>
            </div>


        </div>
    </div>

<div class="d-none" id="lang_selector">

    [% server:prepare_mvcfragmentvars_activelang_name_flag_ison %]
    <button type="button"
        class="lang-btn lang-switch[% server:value_ison_name_activelang_css_class %]"
        data-country-name="[% server:value_name_data_country_name %]"
        data-country-flag="[% server:value_flag_data_country_flag %]"
        [% server:value_ison %]>
        <input type="hidden"
            class="country-selector"
            value="[% server:value_flag_field_value %]">
        [% server:value_name %] </button>

[% server:end_prepare_mvcfragmentvars_activelang_name_flag_ison %]
</div>
    </div>
</footer>

[% script "Scripts/Global/footer.php" bundle="search" config="navigations_footer_search"  %]
