import DkLaw.Basic

namespace DkLaw.D.B20160052705
open DkLaw

def law : Law :=
  ⟨"B20160052705", "/eli/lta/2016/527", "BEKH",
   "Bekendtgørelse om begrænsning af oplysningspligt og undtagelser fra krav om højhastighedsforberedelse af bygninger m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "9 h", 1⟩, ⟨"§ 2, stk. 1", "9 h", 2⟩, ⟨"§ 2, stk. 1", "9 h", 3⟩, ⟨"§ 2, stk. 2", "9 g", 1⟩, ⟨"§ 2, stk. 2", "9 g", 2⟩, ⟨"§ 2, stk. 2", "9 g", 3⟩, ⟨"§ 2, stk. 2", "9 g", 4⟩, ⟨"§ 2, stk. 2", "9 h", 1⟩, ⟨"§ 2, stk. 2", "9 h", 2⟩, ⟨"§ 2, stk. 2", "9 h", 3⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 5", "9 i", 1⟩, ⟨"§ 5", "1", 2⟩, ⟨"§ 6", "9 i", 2⟩, ⟨"§ 6", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 9 h", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 9 h", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 9 h", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 9 g", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 9 g", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 9 g", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 9 g", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 9 h", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 9 h", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 9 h", "missing_para"⟩, ⟨"§ 5", "§ 9 i", "missing_para"⟩, ⟨"§ 6", "§ 9 i", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160052705
