import DkLaw.Basic

namespace DkLaw.D.B20210173805
open DkLaw

def law : Law :=
  ⟨"B20210173805", "/eli/lta/2021/1738", "BEKH",
   "Bekendtgørelse om regler om ro og orden (husordener) på indkvarteringssteder", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 1", "2", 4⟩, ⟨"§ 2, stk. 1", "2", 5⟩, ⟨"§ 2, stk. 1", "2", 6⟩, ⟨"§ 3, stk. 2", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 2, stk. 6", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210173805
