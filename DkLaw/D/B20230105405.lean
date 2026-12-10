import DkLaw.Basic

namespace DkLaw.D.B20230105405
open DkLaw

def law : Law :=
  ⟨"B20230105405", "/eli/lta/2023/1054", "BEKH",
   "Bekendtgørelse om udbetaling af forskud og refusion til de anerkendte a-kasser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 8, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "79", 1⟩, ⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 3", "7", 0⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9, stk. 2", "7", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 22, stk. 3", "10", 3⟩, ⟨"§ 22, stk. 5", "22", 3⟩, ⟨"§ 22, stk. 6", "22", 5⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 79", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230105405
