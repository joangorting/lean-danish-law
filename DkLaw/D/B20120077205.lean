import DkLaw.Basic

namespace DkLaw.D.B20120077205
open DkLaw

def law : Law :=
  ⟨"B20120077205", "/eli/lta/2012/772", "BEKH",
   "Bekendtgørelse om forbrugerindflydelse i vandselskaber", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 8, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "60", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 3", "2", 1⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 4, stk. 6", "4", 3⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 1", "4", 4⟩, ⟨"§ 5, stk. 1", "4", 5⟩, ⟨"§ 5, stk. 2", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 3", "§ 60", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120077205
