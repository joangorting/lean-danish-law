import DkLaw.Basic

namespace DkLaw.D.A20210163229
open DkLaw

def law : Law :=
  ⟨"A20210163229", "/eli/lta/2021/1632", "LBKH",
   "Bekendtgørelse af lov om røgfri miljøer", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"repealed", 0, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 4, []⟩ .leaf)) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)))) "26" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "4" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node .leaf "7 a" ⟨"active", 3, []⟩ .leaf)) "7 b" ⟨"active", 3, []⟩ (.node (.node .leaf "7 c" ⟨"active", 1, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"repealed", 0, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7 a, stk. 2", "7 a", 1⟩, ⟨"§ 7 a, stk. 3", "7 a", 1⟩, ⟨"§ 7 b, stk. 2", "7 b", 1⟩, ⟨"§ 7 b, stk. 3", "7 b", 1⟩, ⟨"§ 7 c", "7 a", 1⟩, ⟨"§ 7 c", "7 b", 1⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 20, stk. 1", "4", 0⟩, ⟨"§ 21, stk. 1", "4", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 26, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210163229
