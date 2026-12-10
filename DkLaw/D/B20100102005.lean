import DkLaw.Basic

namespace DkLaw.D.B20100102005
open DkLaw

def law : Law :=
  ⟨"B20100102005", "/eli/lta/2010/1020", "BEKH",
   "Bekendtgørelse om uddannelse af specialtandlæger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 8, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "13", 0⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 9, stk. 2", "4", 3⟩, ⟨"§ 10, stk. 6", "10", 2⟩, ⟨"§ 10, stk. 6", "10", 3⟩, ⟨"§ 10, stk. 7", "10", 3⟩, ⟨"§ 10, stk. 7", "10", 4⟩, ⟨"§ 10, stk. 7", "10", 6⟩, ⟨"§ 15", "4", 0⟩, ⟨"§ 15", "5", 0⟩, ⟨"§ 15", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100102005
