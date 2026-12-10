import DkLaw.Basic

namespace DkLaw.D.B20230137505
open DkLaw

def law : Law :=
  ⟨"B20230137505", "/eli/lta/2023/1375", "BEKH",
   "Bekendtgørelse om adgang for selvstændige erhvervsdrivende til at bevare medlemskab af Arbejdsmarkedets Tillægspension", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 2, stk. 2", "4", 1⟩, ⟨"§ 2, stk. 2", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230137505
