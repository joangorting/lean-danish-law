import DkLaw.Basic

namespace DkLaw.D.B20060904005
open DkLaw

def law : Law :=
  ⟨"B20060904005", "/eli/retsinfo/2006/9040", "BEKH",
   "Meddelelser fra Søfartsstyrelsen B, Indledende forskrift", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 5", "5", 0⟩, ⟨"§ 4, stk. 2", "4", 2⟩, ⟨"§ 4, stk. 2", "4", 3⟩, ⟨"§ 4, stk. 5", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 5", "§ 5", "missing_para"⟩, ⟨"§ 4, stk. 5", "§ 6", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060904005
