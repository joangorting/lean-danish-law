import DkLaw.Basic

namespace DkLaw.D.B20130135205
open DkLaw

def law : Law :=
  ⟨"B20130135205", "/eli/lta/2013/1352", "BEKH",
   "Bekendtgørelse om ansvarshavende aktuar i Arbejdsmarkedets Tillægspension", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 8, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 8", "6", 2⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "6", 3⟩, ⟨"§ 9, stk. 2", "6", 4⟩, ⟨"§ 9, stk. 2", "6", 5⟩, ⟨"§ 9, stk. 3", "6", 6⟩, ⟨"§ 9, stk. 4", "6", 7⟩, ⟨"§ 10", "2", 0⟩, ⟨"§ 10", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130135205
