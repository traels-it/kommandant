module Kommandant
  class CommandsController < ApplicationController
    before_action :set_command, except: [:index, :new, :create]
    before_action :set_resource_classes, only: [:new, :edit]

    def index
      @commands = Kommandant::Command.all
    end

    def new
      @command = Kommandant::Command.new
    end

    def create
      @command = Kommandant::Command.new(command_params.merge(translations: command_params[:translations].each_pair { |key, value| value.compact_blank! }))

      if @command.save
        redirect_to commands_path, notice: "Command was successfully created."
      else
        render :new
      end
    end

    def show
      if Kommandant.config.recent_commands.enabled
        current_user.recent_commands.prepend(@command.id)
      end
    end

    def edit
    end

    def update
      if @command.update(command_params.merge(translations: command_params[:translations].each_pair { |key, value| value.compact_blank! }))
        redirect_to commands_path, notice: "Command was successfully updated."
      else
        render :edit
      end
    end

    def destroy
      @command.destroy

      redirect_to commands_path, notice: "Command was successfully destroyed."
    end

    private

    def set_command
      @command = Kommandant::Command.find(params[:id])
    end

    def set_resource_classes
      Rails.application.eager_load!
      @resource_classes = ::ApplicationRecord.descendants
    end

    def command_params
      params.require(:command).permit(:icon, :path, :http_method, :resource_class, :redirect_path,
        :search_result_text_method, :admin_only, translations: permitted_translation_params)
    end

    def permitted_translation_params
      I18n.available_locales.map { |locale| {locale => [:name, :placeholder, :result_text]} }
    end
  end
end
