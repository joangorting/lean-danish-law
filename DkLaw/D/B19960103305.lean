import DkLaw.Basic

namespace DkLaw.D.B19960103305
open DkLaw

def law : Law :=
  ⟨"B19960103305", "/eli/lta/1996/1033", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indførselscertifikater for visse jern- og stålvarer med oprindelse i lande, der ikke er medlem af De Europæiske Fællesskaber (EF) eller Den Europæiske ", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960103305
