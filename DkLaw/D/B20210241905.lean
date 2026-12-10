import DkLaw.Basic

namespace DkLaw.D.B20210241905
open DkLaw

def law : Law :=
  ⟨"B20210241905", "/eli/lta/2021/2419", "BEKH",
   "Bekendtgørelse om afgivelse af statistiske oplysninger om varehandel med EU-lande og handel med søgående fartøjer og luftfartøjer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 2", "2", 4⟩, ⟨"§ 3, stk. 4", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210241905
