import DkLaw.Basic

namespace DkLaw.D.B20190111605
open DkLaw

def law : Law :=
  ⟨"B20190111605", "/eli/lta/2019/1116", "BEKH",
   "Bekendtgørelse om opholdsrum m.v. i fiskeskibe", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 6, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)))) "30" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 3, []⟩ .leaf)) "36" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 6, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "40" ⟨"active", 2, []⟩ .leaf))) "41" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 2, []⟩ .leaf) "44" ⟨"active", 4, []⟩ (.node (.node .leaf "45" ⟨"active", 5, []⟩ .leaf) "46" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 1⟩, ⟨"§ 2, stk. 2", "3", 1⟩, ⟨"§ 2, stk. 2", "46", 3⟩, ⟨"§ 7, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 6", "9", 0⟩, ⟨"§ 10, stk. 7", "9", 0⟩, ⟨"§ 11", "10", 2⟩, ⟨"§ 20, stk. 1", "19", 1⟩, ⟨"§ 20, stk. 2", "19", 2⟩, ⟨"§ 45, stk. 2", "45", 2⟩, ⟨"§ 46, stk. 2", "2", 0⟩, ⟨"§ 46, stk. 3", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190111605
