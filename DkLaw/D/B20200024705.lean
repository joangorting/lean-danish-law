import DkLaw.Basic

namespace DkLaw.D.B20200024705
open DkLaw

def law : Law :=
  ⟨"B20200024705", "/eli/lta/2020/247", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indfasning af kvælstof til akvakulturerhvervet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "3", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 7", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200024705
