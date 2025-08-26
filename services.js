const express = require('express');
const router = express.Router();
router.get('/', (req,res)=>res.json({services:['Social Boosting','AI Builder','Domain Registration','Business Registration']}));
module.exports = router;
