import DkLaw.Basic

namespace DkLaw.D.B19910060605
open DkLaw

def law : Law :=
  ⟨"B19910060605", "/eli/lta/1991/606", "BEKH",
   "Bekendtgørelse om godkendelse af frikommuneregulativ nr. 3 a for Allinge-Gudhjem Kommune om erhvervspolitiske initiativer", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 2", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 2, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19910060605
