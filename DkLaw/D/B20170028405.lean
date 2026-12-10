import DkLaw.Basic

namespace DkLaw.D.B20170028405
open DkLaw

def law : Law :=
  ⟨"B20170028405", "/eli/lta/2017/284", "BEKH",
   "Bekendtgørelse om tilskud m.v. til efterskoler og frie fagskoler", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 6, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ .leaf)))) "31" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 5, []⟩ (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 7, []⟩ .leaf)) "37" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "38" ⟨"active", 5, []⟩ .leaf) "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "40" ⟨"active", 2, []⟩ .leaf) "41" ⟨"active", 2, []⟩ .leaf))) "42" ⟨"active", 10, []⟩ (.node (.node (.node (.node .leaf "43" ⟨"active", 4, []⟩ .leaf) "44" ⟨"active", 1, []⟩ .leaf) "45" ⟨"active", 1, []⟩ (.node (.node .leaf "46" ⟨"active", 1, []⟩ .leaf) "47" ⟨"active", 2, []⟩ .leaf)) "48" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 8, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 8, stk. 1", "12", 0⟩, ⟨"§ 8, stk. 1", "14", 0⟩, ⟨"§ 11, stk. 2", "13", 3⟩, ⟨"§ 12, stk. 3", "38", 0⟩, ⟨"§ 12, stk. 3", "40", 1⟩, ⟨"§ 12, stk. 3", "40", 2⟩, ⟨"§ 13, stk. 4", "20", 1⟩, ⟨"§ 14, stk. 1", "14", 2⟩, ⟨"§ 16", "14", 3⟩, ⟨"§ 22, stk. 6", "29", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "13", 1⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 26, stk. 2", "25", 0⟩, ⟨"§ 28", "14", 2⟩, ⟨"§ 33, stk. 1", "28", 0⟩, ⟨"§ 33, stk. 1", "31", 0⟩, ⟨"§ 33, stk. 2", "29", 0⟩, ⟨"§ 34, stk. 2", "1", 0⟩, ⟨"§ 34, stk. 2", "1 a", 0⟩, ⟨"§ 34, stk. 2", "15", 0⟩, ⟨"§ 34, stk. 2", "34", 1⟩, ⟨"§ 36, stk. 5", "37", 0⟩, ⟨"§ 37", "23", 0⟩, ⟨"§ 37", "24", 0⟩, ⟨"§ 42, stk. 10", "42", 6⟩, ⟨"§ 46", "1", 0⟩, ⟨"§ 46", "6", 0⟩, ⟨"§ 46", "7", 0⟩, ⟨"§ 46", "8", 0⟩, ⟨"§ 47, stk. 2", "47", 1⟩, ⟨"§ 48, stk. 2", "29", 0⟩, ⟨"§ 48, stk. 3", "34", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 34, stk. 2", "§ 1 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170028405
