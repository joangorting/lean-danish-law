import DkLaw.Basic

namespace DkLaw.D.B20190004505
open DkLaw

def law : Law :=
  ⟨"B20190004505", "/eli/lta/2019/45", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om import af cannabisudgangsprodukter og fremstilling af cannabismellemprodukter og bekendtgørelse om dyrkning, fremstilling og distribution af cannabisbu", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190004505
