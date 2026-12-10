import DkLaw.Basic

namespace DkLaw.D.B20140125405
open DkLaw

def law : Law :=
  ⟨"B20140125405", "/eli/lta/2014/1254", "BEKH",
   "Bekendtgørelse om støtte til uddannelsesaktiviteter i forbindelse med ikkekommerciel lokal radio- og tv-virksomhed", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "45", 1⟩, ⟨"§ 2, stk. 1", "45", 2⟩, ⟨"§ 2, stk. 1", "47", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 6, stk. 1", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 45", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 45", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 47", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140125405
