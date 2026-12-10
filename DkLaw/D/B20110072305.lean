import DkLaw.Basic

namespace DkLaw.D.B20110072305
open DkLaw

def law : Law :=
  ⟨"B20110072305", "/eli/lta/2011/723", "BEKH",
   "Bekendtgørelse om måling af udledningen af kvælstofoxider (NOx) og om godtgørelse af afgiften", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 9, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 1", "2", 5⟩, ⟨"§ 7, stk. 1", "2", 6⟩, ⟨"§ 7, stk. 1", "2", 7⟩, ⟨"§ 7, stk. 1", "2", 8⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "6", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110072305
