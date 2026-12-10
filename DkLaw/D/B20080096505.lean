import DkLaw.Basic

namespace DkLaw.D.B20080096505
open DkLaw

def law : Law :=
  ⟨"B20080096505", "/eli/lta/2008/965", "BEKH",
   "Bekendtgørelse om brug af sikkerhedsseler m.v. i Grønland", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "39 a", 5⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6", "2", 1⟩, ⟨"§ 6", "4", 2⟩, ⟨"§ 6", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 39 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080096505
