import DkLaw.Basic

namespace DkLaw.D.B20170006705
open DkLaw

def law : Law :=
  ⟨"B20170006705", "/eli/lta/2017/67", "BEKH",
   "Bekendtgørelse om fordeling af udskrevne værnepligtige og behandling af oplysninger om udskrevne værnepligtiges strafbare forhold mv.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "7", 3⟩, ⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "7", 1⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 1", "7", 1⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 2", "8", 0⟩, ⟨"§ 11, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 13", "6", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 15", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170006705
