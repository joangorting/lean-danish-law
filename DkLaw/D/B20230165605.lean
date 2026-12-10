import DkLaw.Basic

namespace DkLaw.D.B20230165605
open DkLaw

def law : Law :=
  ⟨"B20230165605", "/eli/lta/2023/1656", "BEKH",
   "Bekendtgørelse om udbetaling af mobilitetsfremmende ydelser inden for landets grænser fra Arbejdsgivernes Uddannelsesbidrag", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 7, stk. 6", "7", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230165605
