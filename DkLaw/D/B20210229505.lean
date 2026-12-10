import DkLaw.Basic

namespace DkLaw.D.B20210229505
open DkLaw

def law : Law :=
  ⟨"B20210229505", "/eli/lta/2021/2295", "BEKH",
   "Bekendtgørelse om fastsættelse af maksimalt garantibidrag og principper for de årlige tariffer i Arbejdsmarkedets Tillægspension", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210229505
