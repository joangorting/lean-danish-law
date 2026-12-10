import DkLaw.Basic

namespace DkLaw.D.B20240129005
open DkLaw

def law : Law :=
  ⟨"B20240129005", "/eli/lta/2024/1290", "BEKH",
   "Bekendtgørelse om støtte til projekter om aktiviteter med henblik på nedbringelse af behovet for at foretage halekupering af smågrise til fremme af dyrevelfærden i griseproduktionen omfattet af EU's s", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "7", 0⟩, ⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 2", "5", 6⟩, ⟨"§ 4, stk. 3", "5", 1⟩, ⟨"§ 4, stk. 3", "5", 5⟩, ⟨"§ 5, stk. 1", "5", 4⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 5⟩, ⟨"§ 6", "5", 4⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 6", "4", 3⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 9, stk. 1", "5", 4⟩, ⟨"§ 11, stk. 2", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240129005
