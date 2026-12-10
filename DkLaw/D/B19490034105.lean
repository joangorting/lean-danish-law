import DkLaw.Basic

namespace DkLaw.D.B19490034105
open DkLaw

def law : Law :=
  ⟨"B19490034105", "/eli/lta/1949/341", "BEKH",
   "Bekendtgørelse om fredning af fuglelivet på Kolding inderfjord og en del af Kolding å", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19490034105
