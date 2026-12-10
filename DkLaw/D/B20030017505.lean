import DkLaw.Basic

namespace DkLaw.D.B20030017505
open DkLaw

def law : Law :=
  ⟨"B20030017505", "/eli/lta/2003/175", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indvinding af sømaterialer i Samsø Bælt, Sejerø Bugt, Storebælt, Langelandsbælt og Smålandsfarvandet til Storebæltsforbindelsen og bekendtgørelse om in", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030017505
