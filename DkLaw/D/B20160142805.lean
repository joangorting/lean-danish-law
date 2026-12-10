import DkLaw.Basic

namespace DkLaw.D.B20160142805
open DkLaw

def law : Law :=
  ⟨"B20160142805", "/eli/lta/2016/1428", "BEKH",
   "Bekendtgørelse om fastsættelse af bidrag for 2017 fra private arbejdsgivere til finansiering af kommunernes og Udbetaling Danmarks indbetaling af ATP-bidrag ved udbetaling af sygedagpenge, ressourcefo", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160142805
