import DkLaw.Basic

namespace DkLaw.D.B18980010805
open DkLaw

def law : Law :=
  ⟨"B18980010805", "/eli/lta/1898/108", "BEKH",
   "Bekendtgørelse angaaende nogle Forandringer i de ved allerhøjeste Resolution af 28 Januar 1885 autoriserede nye Prædiketekster.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18980010805
