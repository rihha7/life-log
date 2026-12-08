defmodule LifeLogWeb.SidebarComponents do
  use Phoenix.Component

  import LifeLogWeb.IconComponents, only: [
    home_icon: 1, bell_icon: 1, calendar_icon: 1, open_book_icon: 1, heart_icon: 1, map_icon: 1, settings_icon: 1, profile_icon: 1, logout_icon: 1,
  ]

  attr :link, :string, default: "error"
  attr :selected, :boolean, default: false
  attr :icon, :string, default: "home"
  
  def nav_link(assigns) do
    ~H"""
    <button class={[
      "py-1.5 px-4 text-left rounded-sm flex items-center space-x-2.25",
      @selected and "bg-[#1e1a4d] text-white" || "cursor-pointer opacity-80 hover:bg-slate-400/30 hover:opacity-100 ease-hover",
    ]}>
      <%= cond do %>
        <% @icon == "home" -> %> <.home_icon />
        <% @icon == "bell" -> %> <.bell_icon />
        <% @icon == "calendar" -> %> <.calendar_icon />
        <% @icon == "book" -> %> <.open_book_icon />
        <% @icon == "heart" -> %> <.heart_icon />
        <% @icon == "map" -> %> <.map_icon />
        <% @icon == "settings" -> %> <.settings_icon />
        <% @icon == "profile" -> %> <.profile_icon />
      <% end %>

      <span class={[
        "leading-2",
        @icon in ["calendar", "home"] and "mt-0.75",
        @icon in ["reminders", "heart", "map", "settings", "profile"] and "mt-px",
      ]}><%= @link %></span>
    </button>     
    """
  end


  def logout_btn(assigns) do
    ~H"""
    <button class="mt-auto cursor-pointer py-0.5 pl-5 pr-0.5 text-left rounded-full flex justify-between items-center space-x-2.25 bg-[#1e1a4d] text-white border-2 border-[#1e1a4d] hover:text-[#1e1a4d] hover:font-semibold hover:bg-white group ease-hover">
      <span class="leading-2 mt-px">Logout?</span>
      <div class="rounded-full p-1.25 bg-white/70 text-[#1e1a4d] group-hover:bg-[#1e1a4d]/80 group-hover:text-white">
        <.logout_icon />
      </div>
    </button>
    """
  end
end
