import DkLaw.Basic

namespace DkLaw.D.B20150110905
open DkLaw

def law : Law :=
  ⟨"B20150110905", "/eli/lta/2015/1109", "BEKH",
   "Bekendtgørelse om offentliggørelse af afgørelser m.v. i klagesager på sundhedsområdet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "9", 2⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 3⟩, ⟨"§ 6, stk. 1", "2", 2⟩, ⟨"§ 6, stk. 1", "2", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 8, stk. 4", "2", 0⟩, ⟨"§ 8, stk. 5", "2", 2⟩, ⟨"§ 8, stk. 5", "2", 3⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 9, stk. 3", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150110905
