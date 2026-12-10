import DkLaw.Basic

namespace DkLaw.D.B20140081905
open DkLaw

def law : Law :=
  ⟨"B20140081905", "/eli/lta/2014/819", "BEKH",
   "Bekendtgørelse om godkendelse af ejerskab, erhvervelse eller forøgelse af kvalificerede andele i virksomheder, der søger eller har tilladelse til at forvalte alternative investeringsfonde", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "11", 3⟩, ⟨"§ 4, stk. 1", "11", 3⟩, ⟨"§ 5, stk. 1", "11", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 11", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 11", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 11", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140081905
