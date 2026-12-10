import DkLaw.Basic

namespace DkLaw.D.B20070067405
open DkLaw

def law : Law :=
  ⟨"B20070067405", "/eli/lta/2007/674", "BEKH",
   "Bekendtgørelse om placering, kontrol af adskillelse og afregning af indkomne betalinger ved fælles funding", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "152 c", 1⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 9", "2", 1⟩, ⟨"§ 9", "2", 3⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "4", 1⟩, ⟨"§ 9", "4", 3⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 152 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070067405
