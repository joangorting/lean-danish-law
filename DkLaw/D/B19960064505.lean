import DkLaw.Basic

namespace DkLaw.D.B19960064505
open DkLaw

def law : Law :=
  ⟨"B19960064505", "/eli/lta/1996/645", "BEKH",
   "Bekendtgørelse om fremgangsmåde og dokumentation ved indgivelse af krav om tilbagebetaling af arbejdsmarkedsbidrag", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "2", 1⟩, ⟨"§ 4", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960064505
