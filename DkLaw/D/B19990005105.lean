import DkLaw.Basic

namespace DkLaw.D.B19990005105
open DkLaw

def law : Law :=
  ⟨"B19990005105", "/eli/lta/1999/51", "BEKH",
   "Bekendtgørelse om regnskabsaflæggelse for og revision af tilskud m.v. til landsdækkende oplysningsforbund m.fl., der får tilskud i henhold til lov om visse spil, lotterier og væddemål", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 4", "1", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 2", "1", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 14", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19990005105
