import DkLaw.Basic

namespace DkLaw.D.B20190140105
open DkLaw

def law : Law :=
  ⟨"B20190140105", "/eli/lta/2019/1401", "BEKH",
   "Bekendtgørelse om beregning og udbetaling af Arbejdsmarkedets Tillægspension og engangsbeløb i forbindelse med et ATP-medlems død", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 4⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 3", "14 b", 4⟩, ⟨"§ 7, stk. 3", "14 e", 3⟩, ⟨"§ 8, stk. 3", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 3", "§ 14 b", "missing_para"⟩, ⟨"§ 7, stk. 3", "§ 14 e", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190140105
