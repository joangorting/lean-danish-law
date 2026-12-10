import DkLaw.Basic

namespace DkLaw.D.B20040040605
open DkLaw

def law : Law :=
  ⟨"B20040040605", "/eli/lta/2004/406", "BEKH",
   "Bekendtgørelse om tilbagebetaling af opkrævet Særlig Pensionsopsparing for 2004 af dagpenge, godtgørelser m.v., og om tilbageførsel af overført Særlig Pensionsopsparing vedrørende 2004 fra Arbejdsmark", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "17 f", 3⟩, ⟨"§ 2, stk. 1", "17 f", 3⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 3", "2", 2⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "17 f", 3⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 17 f", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 17 f", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 17 f", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040040605
