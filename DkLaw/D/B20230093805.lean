import DkLaw.Basic

namespace DkLaw.D.B20230093805
open DkLaw

def law : Law :=
  ⟨"B20230093805", "/eli/lta/2023/938", "BEKH",
   "Bekendtgørelse for Færøerne om udståelse af strafcelle, anvendelse af forhørscelle og behandlingen af disciplinærsager (disciplinærstrafbekendtgørelsen)", "Disciplinærstrafbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 7, stk. 4", "8", 5⟩, ⟨"§ 7, stk. 4", "8", 0⟩, ⟨"§ 7, stk. 4", "9", 0⟩, ⟨"§ 7, stk. 5", "6", 2⟩, ⟨"§ 8, stk. 4", "6", 0⟩, ⟨"§ 8, stk. 4", "6", 2⟩, ⟨"§ 8, stk. 5", "7", 0⟩, ⟨"§ 8, stk. 5", "7", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230093805
