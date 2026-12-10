import DkLaw.Basic

namespace DkLaw.D.B20100016505
open DkLaw

def law : Law :=
  ⟨"B20100016505", "/eli/lta/2010/165", "BEKH",
   "Bekendtgørelse om orlov til uddannelsessøgende, der har tegnet kontrakt med forsvaret om udsendelse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100016505
