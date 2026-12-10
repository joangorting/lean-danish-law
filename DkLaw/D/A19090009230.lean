import DkLaw.Basic

namespace DkLaw.D.A19090009230
open DkLaw

def law : Law :=
  ⟨"A19090009230", "/eli/lta/1909/92", "LOVH",
   "Lov om anlæg af et Havdige fra Vester Vedsted til Store Darum i Ribe Amt (* 1) (* 2)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 2", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19090009230
