import DkLaw.Basic

namespace DkLaw.D.A20170002629
open DkLaw

def law : Law :=
  ⟨"A20170002629", "/eli/lta/2017/26", "LBKH",
   "Bekendtgørelse af lov om læhegn og tilskud til læplantning", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "11 a" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"repealed", 0, []⟩ .leaf) "13" ⟨"active", 1, []⟩ (.node .leaf "14" ⟨"repealed", 0, []⟩ .leaf))) "15" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "16" ⟨"repealed", 0, []⟩ .leaf) "17" ⟨"repealed", 0, []⟩ (.node .leaf "18" ⟨"repealed", 0, []⟩ .leaf)) "19" ⟨"repealed", 0, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"repealed", 0, []⟩ (.node .leaf "21" ⟨"repealed", 0, []⟩ .leaf)))) "22" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"repealed", 0, []⟩ .leaf) "24" ⟨"repealed", 0, []⟩ (.node .leaf "25" ⟨"repealed", 0, []⟩ .leaf)) "26" ⟨"repealed", 0, []⟩ (.node (.node .leaf "26 a" ⟨"repealed", 0, []⟩ .leaf) "26 b" ⟨"repealed", 0, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf))) "28" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "2", 2⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 11", "2", 2⟩, ⟨"§ 11", "4", 2⟩, ⟨"§ 13", "33", 0⟩, ⟨"§ 13", "36", 0⟩, ⟨"§ 13", "38", 0⟩, ⟨"§ 13", "40", 0⟩, ⟨"§ 13", "41", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13", "§ 33", "missing_para"⟩, ⟨"§ 13", "§ 36", "missing_para"⟩, ⟨"§ 13", "§ 38", "missing_para"⟩, ⟨"§ 13", "§ 40", "missing_para"⟩, ⟨"§ 13", "§ 41", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170002629
