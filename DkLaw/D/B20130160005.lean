import DkLaw.Basic

namespace DkLaw.D.B20130160005
open DkLaw

def law : Law :=
  ⟨"B20130160005", "/eli/lta/2013/1600", "BEKH",
   "Bekendtgørelse om gebyrer for håndtering m.v. af humane væv og celler", "",
   (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 6", "2", 0⟩, ⟨"§ 1, stk. 6", "3", 0⟩, ⟨"§ 1, stk. 6", "4", 0⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130160005
