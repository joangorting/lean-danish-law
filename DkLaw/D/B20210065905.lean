import DkLaw.Basic

namespace DkLaw.D.B20210065905
open DkLaw

def law : Law :=
  ⟨"B20210065905", "/eli/lta/2021/659", "BEKH",
   "Bekendtgørelse om revision af de anerkendte a-kasser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 7, stk. 2", "7", 3⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 3", "22", 0⟩, ⟨"§ 22", "9", 0⟩, ⟨"§ 22", "9", 2⟩, ⟨"§ 22", "9", 3⟩, ⟨"§ 22", "10", 0⟩, ⟨"§ 22", "11", 0⟩, ⟨"§ 22", "12", 0⟩, ⟨"§ 22", "12", 2⟩, ⟨"§ 22", "12", 1⟩, ⟨"§ 22", "12", 3⟩, ⟨"§ 22", "8", 5⟩, ⟨"§ 22", "13", 0⟩, ⟨"§ 22", "14", 0⟩, ⟨"§ 22", "15", 0⟩, ⟨"§ 22", "16", 0⟩, ⟨"§ 22", "17", 0⟩, ⟨"§ 22", "17", 1⟩, ⟨"§ 22", "17", 3⟩, ⟨"§ 22", "18", 0⟩, ⟨"§ 22", "19", 0⟩, ⟨"§ 22", "2", 0⟩, ⟨"§ 22", "22", 1⟩, ⟨"§ 22", "22", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 22", "§ 22, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210065905
