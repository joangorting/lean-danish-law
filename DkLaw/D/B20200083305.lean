import DkLaw.Basic

namespace DkLaw.D.B20200083305
open DkLaw

def law : Law :=
  ⟨"B20200083305", "/eli/lta/2020/833", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om mulighed for midlertidig fravigelse af forpligtelser for det offentlige og af privates rettigheder over for det offentlige på socialområdet som led i h", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 5", "2", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200083305
