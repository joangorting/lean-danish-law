import DkLaw.Basic

namespace DkLaw.D.B19890070705
open DkLaw

def law : Law :=
  ⟨"B19890070705", "/eli/lta/1989/707", "BEKH",
   "Bekendtgørelse om beregning af den afgiftspligtige vægt for produkter, der indeholder chlorfluorcarboner og haloner", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 3", "3", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19890070705
