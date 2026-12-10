import DkLaw.Basic

namespace DkLaw.D.B20210039605
open DkLaw

def law : Law :=
  ⟨"B20210039605", "/eli/lta/2021/396", "BEKH",
   "Bekendtgørelse om offentligt udbud ved salg af kommunens henholdsvis regionens faste ejendomme", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 7", "3", 1⟩, ⟨"§ 8", "4", 1⟩, ⟨"§ 9", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210039605
