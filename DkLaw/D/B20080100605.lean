import DkLaw.Basic

namespace DkLaw.D.B20080100605
open DkLaw

def law : Law :=
  ⟨"B20080100605", "/eli/lta/2008/1006", "BEKH",
   "Bekendtgørelse om synsfri sammenkobling af lastbil og påhængskøretøj med en tilladt totalvægt på over 3.500 kg", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 9, stk. 2", "7", 1⟩, ⟨"§ 10", "2", 0⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080100605
