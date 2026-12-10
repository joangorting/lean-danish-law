import DkLaw.Basic

namespace DkLaw.D.B20140038705
open DkLaw

def law : Law :=
  ⟨"B20140038705", "/eli/lta/2014/387", "BEKH",
   "Bekendtgørelse for Grønland om procedurer for grænsekontrolstedernes veterinærkontrol af fiskevarer og levende muslinger m.m. samt biprodukter heraf og produkter fremstillet af disse biprodukter, der ", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 1", "6", 4⟩, ⟨"§ 6, stk. 4", "7", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "4", 1⟩, ⟨"§ 11, stk. 1", "4", 2⟩, ⟨"§ 11, stk. 1", "5", 3⟩, ⟨"§ 11, stk. 1", "5", 4⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 1", "7", 1⟩, ⟨"§ 11, stk. 1", "4", 3⟩, ⟨"§ 11, stk. 2", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140038705
