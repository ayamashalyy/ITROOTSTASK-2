//
//  PostsCell.swift
//  ITROOTSTASK
//
//  Created by  Alaa Muhamed on 1/30/26.
//

import UIKit

class PostsCell: UITableViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var desLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configrationCell(Model: PostsModelElement){
        titleLabel.text = Model.title
        desLabel.text = Model.body
    }
    
}
