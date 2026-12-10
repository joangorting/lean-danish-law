import DkLaw.Basic

namespace DkLaw.D.B20230162105
open DkLaw

def law : Law :=
  ⟨"B20230162105", "/eli/lta/2023/1621", "BEKH",
   "Bekendtgørelse om medlemskab, bidragspligt, beregning og indberetning af bidrag til Arbejdsmarkedets Tillægspension", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 1", "4", 4⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 4", "4", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 2", "2", 1⟩, ⟨"§ 13, stk. 2", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230162105
