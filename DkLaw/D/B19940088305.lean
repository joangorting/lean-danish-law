import DkLaw.Basic

namespace DkLaw.D.B19940088305
open DkLaw

def law : Law :=
  ⟨"B19940088305", "/eli/lta/1994/883", "BEKH",
   "Bekendtgørelse om orlov til uddannelsessøgende, der ved kontrakt med forsvaret stiller sig til rådighed for FN-tjeneste mv.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940088305
