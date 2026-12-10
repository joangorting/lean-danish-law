import DkLaw.Basic

namespace DkLaw.D.A20240007129
open DkLaw

def law : Law :=
  ⟨"A20240007129", "/eli/lta/2024/71", "LBKH",
   "Bekendtgørelse af lov om revision af den kommunale inddeling", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 5, []⟩ .leaf) "27" ⟨"active", 6, []⟩ .leaf)) "28" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "29" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf)))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node .leaf "37" ⟨"active", 1, []⟩ .leaf)) "38" ⟨"active", 1, []⟩ (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "40" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "41" ⟨"active", 1, []⟩ .leaf) "42" ⟨"active", 2, []⟩ (.node .leaf "43" ⟨"active", 5, []⟩ .leaf)) "44" ⟨"active", 1, []⟩ (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 1, []⟩ .leaf))) "47" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "48" ⟨"active", 1, []⟩ .leaf) "49" ⟨"repealed", 0, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "50" ⟨"repealed", 0, []⟩ (.node (.node .leaf "51" ⟨"repealed", 0, []⟩ .leaf) "51 a" ⟨"active", 1, []⟩ .leaf)) "52" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "53" ⟨"active", 1, []⟩ .leaf) "54" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 2", "1", 2⟩, ⟨"§ 7", "9", 1⟩, ⟨"§ 8, stk. 2", "11", 2⟩, ⟨"§ 8, stk. 3", "11", 5⟩, ⟨"§ 9, stk. 1", "19", 0⟩, ⟨"§ 11, stk. 1", "5", 2⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 18", "67", 0⟩, ⟨"§ 18", "68", 0⟩, ⟨"§ 19", "20", 0⟩, ⟨"§ 19", "23", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 33, stk. 1", "33", 2⟩, ⟨"§ 39", "37", 0⟩, ⟨"§ 39", "38", 0⟩, ⟨"§ 42, stk. 2", "42", 1⟩, ⟨"§ 43, stk. 3", "43", 2⟩, ⟨"§ 43, stk. 5", "43", 1⟩, ⟨"§ 44", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 18", "§ 67", "missing_para"⟩, ⟨"§ 18", "§ 68", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240007129
