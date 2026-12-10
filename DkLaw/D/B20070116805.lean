import DkLaw.Basic

namespace DkLaw.D.B20070116805
open DkLaw

def law : Law :=
  ⟨"B20070116805", "/eli/lta/2007/1168", "BEKH",
   "Bekendtgørelse om arbejdspladsvurdering i Grønland", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 5⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 2", "3", 3⟩, ⟨"§ 4, stk. 2", "3", 4⟩, ⟨"§ 4, stk. 2", "3", 5⟩, ⟨"§ 7, stk. 3", "2", 0⟩, ⟨"§ 7, stk. 3", "3", 1⟩, ⟨"§ 7, stk. 3", "3", 2⟩, ⟨"§ 7, stk. 3", "3", 3⟩, ⟨"§ 7, stk. 3", "3", 4⟩, ⟨"§ 7, stk. 3", "3", 5⟩, ⟨"§ 7, stk. 3", "4", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070116805
