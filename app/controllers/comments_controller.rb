class CommentsController < ApplicationController
    def create
        @post = Post.find(params[:post_id])
        @comment = current_user.comments.new(comment_params)
        @comment.post_id = @post.id #不足していたので追記
        if @comment.save
             # 成功時 → 投稿詳細ページにリダイレクト
            redirect_to post_path(@post) #
        else
             # 失敗時 → show.html.erb を再表示
            @post = Post.find(params[:post_id])
            @comments = @post.comments.page(params[:page]).per(7).reverse_order
            render 'posts/show', status: :unprocessable_entity
        end
    end
    
    def destroy
        Comment.find_by(id: params[:id], post_id: params[:post_id]).destroy
        redirect_to post_path(params[:post_id])
    end
    
    private
    def comment_params
        params.require(:comment).permit(:comment)
    end
end
